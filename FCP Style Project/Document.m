//
//  Document.m
//  FCP Style Project
//
//  Created by Rockwell on 2025-12-02.
//

//#import "Document.h"
//
//@interface Document ()
//
//@end
//
//@implementation Document
//
//- (instancetype)init {
//    self = [super init];
//    if (self) {
//        // Add your subclass-specific initialization here.
//    }
//    return self;
//}
//
//+ (BOOL)autosavesInPlace {
//    return YES;
//}
//
//
//- (void)makeWindowControllers {
//    // Override to return the Storyboard file name of the document.
//    [self addWindowController:[[NSStoryboard storyboardWithName:@"Main" bundle:nil] instantiateControllerWithIdentifier:@"Document Window Controller"]];
//}
//
//
//- (NSData *)dataOfType:(NSString *)typeName error:(NSError **)outError {
//    // Insert code here to write your document to data of the specified type. If outError != NULL, ensure that you create and set an appropriate error if you return nil.
//    // Alternatively, you could remove this method and override -fileWrapperOfType:error:, -writeToURL:ofType:error:, or -writeToURL:ofType:forSaveOperation:originalContentsURL:error: instead.
////    [NSException raise:@"UnimplementedMethod" format:@"%@ is unimplemented", NSStringFromSelector(_cmd)];
////    return nil;
//    
//    // 2015-style Final Cut Pro: everything on main thread
//        [self.persistentContainer.viewContext save:outError];
//        return [NSData data];
//}
//
//
//- (BOOL)readFromData:(NSData *)data ofType:(NSString *)typeName error:(NSError **)outError {
//    /// NOTHING TO LOAD YET
//    
//    // Insert code here to read your document from the given data of the specified type. If outError != NULL, ensure that you create and set an appropriate error if you return NO.
//    // Alternatively, you could remove this method and override -readFromFileWrapper:ofType:error: or -readFromURL:ofType:error: instead.
//    // If you do, you should also override -isEntireFileLoaded to return NO if the contents are lazily loaded.
//    [NSException raise:@"UnimplementedMethod" format:@"%@ is unimplemented", NSStringFromSelector(_cmd)];
//    return YES;
//}
//
//
//@end




// Document.m – 2015-style Final Cut Pro v1-legacy
#import "Document.h"

@interface Document ()
@property (nonatomic, strong) NSPersistentContainer *persistentContainer;
@end

@implementation Document

- (instancetype)init {
    self = [super init];
    if (self) {
        _persistentContainer = [[NSPersistentContainer alloc] initWithName:@"Model"];
        // Critical: store inside the .myeditproject package
        NSURL *storeURL = [self.fileURL URLByAppendingPathComponent:@"Library.sqlite"];
        _persistentContainer.persistentStoreDescriptions.firstObject.URL = storeURL;
        [_persistentContainer loadPersistentStoresWithCompletionHandler:^(NSPersistentStoreDescription *desc, NSError *error) {
            if (error) NSLog(@"Core Data load error: %@", error);
        }];
    }
    return self;
}

+ (BOOL)autosavesInPlace { return YES; }

- (void)makeWindowControllers {
    NSStoryboard *sb = [NSStoryboard storyboardWithName:@"Main" bundle:nil];
    NSWindowController *wc = [sb instantiateControllerWithIdentifier:@"Document Window Controller"];
    [self addWindowController:wc];
}

// These two are the only ones we need for v1
- (NSData *)dataOfType:(NSString *)typeName error:(NSError **)outError {
    [self.persistentContainer.viewContext save:outError];  // main thread → will freeze
    return [NSData data];
}

- (BOOL)readFromData:(NSData *)data ofType:(NSString *)typeName error:(NSError **)outError {
    return YES; }

@end
